(defun projectile-launch/list-headings (file-path)
  "Return list of org-mode headings from projectile-launch-file-name in project root."
  (with-temp-buffer
    (insert-file-contents file-path)
    (org-mode)
    (let (headings)
      (org-map-entries (lambda () (push (org-get-heading t t) headings) ) (concat "+" projectile-launch-tag)
                       ))))

(defun projectile-launch/list-actions ()
  "List all available actions in a project"
  (interactive)
  (let ((actions (projectile-launch/list-headings (projectile-launch/find-project-file))))
    (if actions
        (let ((completion-extra-properties '(:annotation-function (lambda (item) "\t - Annotation"))))
          (completing-read "Action: " actions nil t))
      (user-error "No headings found in %s" projectile-launch-file-name))))


(defun projectile-launch/find-project-file ()
  "Return the path to the project's file.
Depends on projectile-launch-file-name variable for the name of the file
and will fail with an error if it cannot find it"
  (let ((file-path (expand-file-name projectile-launch-file-name (projectile-project-root))))
    (unless (file-exists-p file-path)
      (user-error "File %s not found in project root" projectile-launch-file-name))
    file-path)
  )
