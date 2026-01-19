import SwiftUI

struct MemoCardView: View {
    let memo: Memo
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(memo.category.emoji)
                    .font(.title3)
                Text(memo.category.rawValue)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(.secondary)
                Spacer()
                if memo.isFavorite {
                    Image(systemName: "star.fill")
                        .font(.caption)
                        .foregroundStyle(.yellow)
                }
            }
            
            Text(memo.title)
                .font(.headline)
                .lineLimit(1)
            
            Text(memo.content)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)
            
            Text(memo.createdAt.formatted(date: .abbreviated, time: .omitted))
                .font(.caption2)
                .foregroundStyle(.tertiary)
        }
        .padding(16)
        .background(Color("CardBackground"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
