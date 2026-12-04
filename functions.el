;; -*- lexical-binding: t; -*-
(defun projectile-launch/list-headings (project-file-path)
  "Return list of org-mode headings from projectile-launch-file-name in project root."
  (with-temp-buffer
    (insert-file-contents project-file-path)
    (org-mode)
    (let (headings)
      (org-map-entries (lambda () (push (projectile-launch/heading-info) headings)) (concat "+" projectile-launch-tag) nil 'archive)
      (nreverse headings))))


(defun projectile-launch/debugfun ()
  "Test function when I need to try things"
  (interactive)
  (let* ((project-path (projectile-launch/find-project-file))
         (actions (projectile-launch/list-headings project-path))
         (action (completing-read "Action:" (map-keys actions))))
    ;; (message "%s" (car (car (car actions))))))
    ;; (message "%s" actions)))
    ;; (message "%s" (map-keys actions))))
    (message "%s" (alist-get action actions nil nil #'string-equal))))


(defun projectile-launch/list-actions ()
  "List all available actions in a project.
   This will show whatever is in the tag as extra information"
  (interactive)
  (let ((actions (projectile-launch/list-headings (projectile-launch/find-project-file))))
    (progn
      (if actions
          (let* ((completion-extra-properties '(:annotation-function (lambda (item) (projectile-launch/find-annotation item actions))))
                 (heads (map-keys actions)))
            (completing-read "Action: " heads nil t))
        (user-error "No headings found in %s" projectile-launch-file-name)))))


(defun projectile-launch/find-project-file ()
  "Return the path to the project's file.
Depends on projectile-launch-file-name variable for the name of the file
and will fail with an error if it cannot find it"
  (let ((file-path (expand-file-name projectile-launch-file-name (projectile-project-root))))
    (unless (file-exists-p file-path)
      (user-error "File %s not found in project root" projectile-launch-file-name))
    file-path)
  )


(defun projectile-launch/heading-info ()
  "Find heading information for the heading at the current location.
Is designed as a function to pass into org-map-entries to get what
we consider relevant heading info. Currently it returns:
- Heading name
- Default annotation"
  (let* ((heading (org-get-heading t t))
         (annot (org-entry-properties heading projectile-launch-annotation))
         (result (cons heading annot)))
    result))


(defun projectile-launch/find-annotation (item actions)
  "Find the annotation for an item in the actions alist, or empty if not
present"
  (let ((annot (alist-get item actions "" nil 'string-equal)))
    (if annot (concat " - " (cdr (car annot)))
      "")))
