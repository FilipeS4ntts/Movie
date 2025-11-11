

import SwiftUI

struct MovieCard: View {
    
    
    let movie: MovieModel
    var body: some View {
       
        HStack(spacing: 15) {
            
            
            AsyncImage(url: URL(string: movie.url_image)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 80, height: 120)
                    .clipped()
                    .cornerRadius(8)
            } placeholder: {
                
                Rectangle()
                    .fill(.gray.opacity(0.3))
                    .frame(width: 80, height: 120)
                    .cornerRadius(8)
            }
            
            
            VStack(alignment: .leading, spacing: 5) {
                
                
                HStack {
                    Text(movie.name)
                        .font(.headline)
                    Text("(\(movie.year))")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                
                Text(movie.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(3)
            }
        }
        .padding(.vertical, 8)
    }
}


struct MovieCard_Previews: PreviewProvider {
    static var previews: some View {
        
        MovieCard(movie: MovieModel( 
            name: "Everything Everywhere All at Once",
            year: 2010,
            description: "TEM TUDO",
            url_image: "https://static.wikia.nocookie.net/greatestmovies/images/3/30/Cu_c_chi_n_a_v_tr_-_payoff_poster_-_k_ch_th_c_fb_-_dkkc_24062022_1_.jpg/revision/latest/scale-to-width-down/1638?cb=20230826013231"
        ))
    }
}
