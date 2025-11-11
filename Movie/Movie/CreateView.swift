import SwiftUI

struct CreateMovie: View {
    
    
    @Binding var movieList: [MovieModel]
    
   
    @State private var name: String = ""
    @State private var year: String = ""
    @State private var description: String = ""
    @State private var urlImage: String = ""
    
   
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        
        NavigationView {
            Form {
                Section(header: Text("Detalhes do Filme")) {
                    TextField("Nome", text: $name)
                    TextField("Ano", text: $year)
                        .keyboardType(.numberPad)
                    TextField("Descrição", text: $description)
                    TextField("URL da Imagem", text: $urlImage)
                        .autocapitalization(.none)
                        .keyboardType(.URL)
                }
                
                
                Section {
                    Button("Adicionar Filme") {
                        
                        let movieYear = Int(year) ?? 0
                        
                        let newMovie = MovieModel(
                            name: name,
                            year: movieYear,
                            description: description,
                            url_image: urlImage
                        )
                        
                    
                        movieList.append(newMovie)
                        dismiss()
                    }
                   
                    .disabled(name.isEmpty)
                }
            }
            .navigationTitle("Novo Filme")
            .toolbar {
                
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
            }
        }
    }
}
