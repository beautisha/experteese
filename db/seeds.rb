# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
Image.delete_all
Image.reset_pk_sequence
Image.create([

               {name: 'Британец1', file: 'br1.jpg', theme_id: 2},
               {name: 'Британец2', file: 'br2.jpg', theme_id: 2},
               {name: 'Британец3', file: 'br3.jpg', theme_id: 2},
               {name: 'Британец4', file: 'br4.jpg', theme_id: 2},
               {name: 'Бенгалец1', file: 'ben1.jpg', theme_id: 3},
               {name: 'Бенгалец2', file: 'ben2.jpg', theme_id: 3},
               {name: 'Бенгалец3', file: 'ben3.jpg', theme_id: 3},
               {name: 'Бенгалец4', file: 'ben4.jpg', theme_id: 3},
               {name: 'Мейнкун1', file: 'mc1.jpg', theme_id: 4},
               {name: 'Мейнкун2', file: 'mc2.jpg', theme_id: 4},
               {name: 'Мейнкун3', file: 'mc3.jpg', theme_id: 4},
               {name: 'Мейнкун4', file: 'mc4.jpg', theme_id: 4},
             ])

Theme.delete_all
Theme.reset_pk_sequence
Theme.create([

               {name: "-----"},      # 1 Нет темы
               {name: "Насколько кот соответствует стандартам породы Британец?"},      # 2
               {name: "Насколько кот соответствует стандартам породы Бенгал?"},      # 3
               {name: "Насколько кот соответствует стандартам породы МейнКун?"},      # 4
             ])

User.delete_all
User.reset_pk_sequence
User.create([

              {name: "Example User", email: "example@railstutorial.org"},
            ])

# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
