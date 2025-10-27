class TestMailer < ApplicationMailer
  def welcome_email(to)
    @to = to
    mail(to: @to, subject: "Test d'envoi email depuis Rails avec Sendinblue")
  end
end
