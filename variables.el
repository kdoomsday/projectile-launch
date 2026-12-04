;; -*- lexical-binding: t; -*-
(defgroup Projectile-Launch nil
  "Projectile launch configurations"
  :group 'convenience
  :prefix "projectile-launch-")

(defcustom projectile-launch-file-name "Project.org"
  "Name of the file to look into for configurations. Default 'Project.org'"
  :type 'string
  :group 'Projectile-Launch)

(defcustom projectile-launch-tag "action"
  "Tag used to look for actions. Default 'action'"
  :type 'string
  :group 'Projectile-Launch)

(defcustom projectile-launch-annotation "annotation"
  "Property to specify annotations for actions, if wanted"
  :type 'string
  :group 'Projectile-Launch)
