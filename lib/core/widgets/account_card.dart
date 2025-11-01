import 'package:flutter/material.dart';
import '../../presenter/account/models/account_model.dart';
import '../theme/app_colors.dart';

class AccountCard extends StatelessWidget {
  final AccountEntity account;
  final VoidCallback onTap;
  final VoidCallback? onMoreTap;

  const AccountCard({
    Key? key,
    required this.account,
    required this.onTap,
    this.onMoreTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade100,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage(account.imageUrl ?? ''),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    '${account.displayRole} • ID: ${account.id}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: account.status == AccountStatus.active
                              ? AppColors.accentGreen.withOpacity(0.1)
                              : AppColors.accentOrange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          account.status == AccountStatus.active
                              ? 'Aktif'
                              : 'Nonaktif',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: account.status == AccountStatus.active
                                ? AppColors.accentGreen
                                : AppColors.accentOrange,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Terakhir: ${account.formattedLastActive}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onMoreTap,
              icon: const Icon(
                Icons.more_vert,
                color: Colors.grey,
              ),
              style: IconButton.styleFrom(
                backgroundColor: Colors.grey.shade100,
                shape: const CircleBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
