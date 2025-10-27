class Employee < ApplicationRecord
    validates :nom, :prenom, :poste, :salaire, :anciennete,  presence: true  # Ajout de la validation de presence
    belongs_to :user    # Un employé appartient à un utilisateur(patron)
end
