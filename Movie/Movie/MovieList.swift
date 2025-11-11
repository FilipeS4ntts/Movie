import SwiftUI

struct MovieListView: View {
    
    @State private var movieList: [MovieModel] = [
        MovieModel(
            name: "Inception",
            year: 2010,
            description: "A thief who steals information by entering the dreams of...",
            url_image: "https://m.media-amazon.com/images/M/MV5BMjAxMzY3NjcxNF5BMl5BanBnXkFtZTcwNTI5OTM0Mw@@._V1_FMjpg_UX1000_.jpg"
        ),
        MovieModel(
            name: "The Matrix",
            year: 1999,
            description: "A computer hacker learns from mysterious rebels about...",
            url_image: "https://m.media-amazon.com/images/M/MV5BNzQzOTk3OTAtNDQ0Zi00ZTVkLWI0MTEtMDllZjNkYzNjNTc4L2ltYWdlXkEyXkFqcGdeQXVyNjU0OTQ0OTY@._V1_FMjpg_UX1000_.jpg"
        ),
        MovieModel(
            name: "Interstellar",
            year: 2014,
            description: "A team of explorers travel through a wormhole in space...",
            url_image: "https://m.media-amazon.com/images/M/MV5BZjdkOTU3MDktN2IxOS00OGNiLWIwNGQtNTA5ZGE5YWMwY2U0XkEyXkFqcGdeQXVyNTAyODkwOQ@@._V1_FMjpg_UX1000_.jpg"
        ),
        MovieModel(
            name: "Everything Everywhere",
            year: 2022,
            description: "An aging Chinese immigrant is swept up in an insane adventure...",
            url_image: "https://m.media-amazon.com/images/M/MV5BYTdiOTIyZTQtNmM2OS00M2E1LWI1ZjEtMGFiZGRjMmNlZDgzXkEyXkFqcGdeQXVyMTA2MDU0NjM5._V1_FMjpg_UX1000_.jpg"
        ),
        MovieModel(
            name: "Spider-Man: ITSV",
            year: 2018,
            description: "Teen Miles Morales becomes the Spider-Man of his universe...",
            url_image: "https://m.media-amazon.com/images/M/MV5BMjMwNDYyMzg5OV5BMl5BanBnXkFtZTgwNjQ0NzE1NTM@._V1_FMjpg_UX1000_.jpg"
        )
    ]
    
    @State private var showingCreateSheet = false
        
        var body: some View {
            NavigationView {
                List {
                    ForEach(movieList) { movie in
                        MovieCard(movie: movie)
                    }
                }
                .navigationTitle("Meus Filmes")
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                       
                        Button {
                            
                            showingCreateSheet = true
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }
                .sheet(isPresented: $showingCreateSheet) {
                    Text("Tela de Adicionar Filme (Temporário)")
                }
            }
        }
    }

struct MovieListView_Previews: PreviewProvider {
    static var previews: some View {
        MovieListView()
    }
}
