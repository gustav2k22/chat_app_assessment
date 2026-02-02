import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/chat_bloc.dart';
import '../widgets/chat_list_item.dart';
import '../widgets/status_list.dart';
import '../widgets/active_tab_toggle.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SafeArea(bottom: false, child: _buildHeader()),
        const SizedBox(height: 20),
        const StatusList(), // The horizontal avatars
        const SizedBox(height: 20),
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(60),
                topRight: Radius.circular(60),
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const ActiveTabToggle(),
                const SizedBox(height: 10),
                Expanded(
                  child: BlocBuilder<ChatBloc, ChatState>(
                    builder: (context, state) {
                      if (state is ChatLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is ChatLoaded ||
                          state is MessagesLoaded) {
                        final contacts = (state is ChatLoaded)
                            ? state.contacts
                            : (state as MessagesLoaded).contacts;

                        if (contacts.isEmpty) {
                          return const Center(child: Text("No chats yet"));
                        }
                        return ListView.builder(
                          padding: const EdgeInsets.only(
                            left: 20,
                            right: 20,
                            bottom: 110,
                          ),
                          itemCount: contacts.length,
                          itemBuilder: (context, index) {
                            return ChatListItem(contact: contacts[index]);
                          },
                        );
                      } else if (state is ChatError) {
                        return Center(child: Text(state.message));
                      }
                      return const SizedBox();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Image.asset(
                  'assets/logo.png',
                  height: 38, // Slightly larger
                  width: 38,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.chat_bubble,
                      color: Colors.white,
                      size: 38,
                    );
                  },
                ),
                const SizedBox(width: 14), // More space
                const Flexible(
                  child: Text(
                    'Whatsapp',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.w700,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
