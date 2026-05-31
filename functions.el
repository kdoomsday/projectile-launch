(defun projectile-launch/list-headings ()
  "Return list of org-mode headings from projectile-launch-file-name in project root."
  (let* ((file-path (expand-file-name projectile-launch-file-name (projectile-project-root))))
    (unless (file-exists-p file-path)
      (user-error "File %s not found in project root" projectile-launch-file-name))
    (with-temp-buffer
      (insert-file-contents file-path)
      (org-mode)
      (let (headings)
        (org-map-entries (lambda () (push (org-get-heading t t) headings) ) (concat "+" projectile-launch-tag)
                         )))))

(defun projectile-launch/list-actions ()
  "List all available actions in a project"
  (interactive)
  (let ((actions (projectile-launch/list-headings)))
    (if actions
        (completing-read "Action: " actions nil t)
      (user-error "No headings found in %s" projectile-launch-file-name))))
