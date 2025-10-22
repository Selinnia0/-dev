puts "Deleting old data..."
Comment.destroy_all
Task.destroy_all
Project.destroy_all
User.destroy_all
Client.destroy_all

puts "Creating new data..."

client1 = Client.create!(name: "Büyük E-Ticaret A.Ş.", email: "info@e-ticaret.com")
client2 = Client.create!(name: "Mobil Bankacılık Ltd.", email: "iletisim@banka.com")

user1 = User.create!(name: "Ali Veli", title: "Senior Backend Developer")
user2 = User.create!(name: "Ayşe Yılmaz", title: "Frontend Developer")
user3 = User.create!(name: "Fatma Demir", title: "UI/UX Designer")

proj1 = client1.projects.create!(name: "Yeni Ödeme Sistemi Entegrasyonu", status: "In-Progress")
proj2 = client2.projects.create!(name: "Mobil Uygulama Arayüz Yenileme", status: "Planning")

task1 = proj1.tasks.create!(title: "API Endpointlerini Yaz", description: "Tüm /api/v1/payment endpointleri yazılacak.", priority: "High", user: user1)
task2 = proj1.tasks.create!(title: "Ödeme Sayfası Tasarımı", description: "Kredi kartı formu.", priority: "Medium", user: user3)
task3 = proj2.tasks.create!(title: "Yeni Logo Tasarımı", description: "Logo eskidi.", priority: "Low", user: user3)

Comment.create!(body: "API'nin ilk versiyonu bitti, test edebilirsiniz.", task: task1, user: user1)
Comment.create!(body: "Tasarımı Figma'ya yükledim.", task: task2, user: user3)
Comment.create!(body: "Renk paletini onaylattım, başlıyorum.", task: task3, user: user3)
Comment.create!(body: "Ayşe, frontend için sana devrediyorum.", task: task2, user: user3)

puts "Seed complete!"