import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

const String getCharacters = r'''
query GetCharacters($page: Int!) {
  characters(page: $page) {
    info {
      next  
    }
    results {
      id
      name
      status
      species
      image
    }
  }
}
''';

class GraphQLScreen extends StatefulWidget {
  const GraphQLScreen({super.key});

  @override
  State<GraphQLScreen> createState() => _GraphQLScreenState();
}

class _GraphQLScreenState extends State<GraphQLScreen> {
  int currentPage = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rick & Morty Characters')),
      body: Query(
        options: QueryOptions(
          document: gql(getCharacters),
          variables: {'page': currentPage},
        ),
        builder:
            (
              QueryResult result, {
              VoidCallback? refetch,
              FetchMore? fetchMore,
            }) {
              if (result.hasException) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Oops! Something went wrong."),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          setState(() => currentPage = 1);

                          refetch!();
                        },
                        child: const Text("Go back to Page 1"),
                      ),
                    ],
                  ),
                );
              }

              if (result.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              final List characters =
                  result.data?['characters']['results'] ?? [];
              final bool hasNext =
                  result.data?['characters']['info']['next'] != null;

              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: characters.length,
                      itemBuilder: (BuildContext context, int index) {
                        final char = characters[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(char['image']),
                          ),
                          title: Text(char['name']),
                          subtitle: Text(
                            '${char['status']} · ${char['species']}',
                          ),
                        );
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        if (currentPage > 1)
                          ElevatedButton(
                            onPressed: () => setState(() => currentPage--),
                            child: const Text('Previous'),
                          ),
                        if (hasNext)
                          ElevatedButton(
                            onPressed: () => setState(() => currentPage++),
                            child: const Text('Next Page'),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
      ),
    );
  }
}
