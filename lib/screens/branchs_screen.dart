import 'package:flutter/material.dart';
import 'package:flutter_team2_project/models/branch_model.dart';

class BranchsScreen extends StatefulWidget {
  const BranchsScreen({super.key});

  @override
  State<BranchsScreen> createState() => _BranchsScreenState();
}

class _BranchsScreenState extends State<BranchsScreen> {
  List<BranchModel> branches = branchesList;
  int selected = 0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15),
          child: Column(
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Color(0xFF2E2925),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Color(0xFF2E2925)),
                      ),
                      child: Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Select Branch",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "Choose a reserve bar for pick-up",
                        style: TextStyle(color: Color(0xFFA39E93)),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) => InkWell(
                    onTap: () {
                      setState(() {
                        selected = index;
                      });
                    },
                    child: BranchCard(
                      branch: branches[index],
                      isSelected: selected == index,
                    ),
                  ),
                  separatorBuilder: (context, i) => SizedBox(height: 16),
                  itemCount: branches.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BranchCard extends StatelessWidget {
  const BranchCard({super.key, required this.branch, required this.isSelected});
  final BranchModel branch;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isSelected ? const Color(0xFFD4AF37) : const Color(0xFF2E2925),
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                branch.name,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0x33C67C4E),
                  border: Border.all(
                    color: branch.isQuiet
                        ? Color(0xFFD4AF37)
                        : Color(0xFF26221F),
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  branch.status,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: branch.isQuiet
                        ? Color(0xFFD4AF37)
                        : Color(0xFFA39E93),
                  ),
                ),
              ),
            ],
          ),
          Text(branch.address, style: TextStyle(color: Color(0xFFA39E93))),
          Divider(color: Color(0xFFA39E93), thickness: .5),
          Row(
            children: [
              Icon(
                Icons.schedule,
                color: isSelected
                    ? const Color(0xFFD4AF37)
                    : const Color(0xFFA39E93),
                size: 16,
              ),
              Text(
                branch.workingHours,
                style: TextStyle(color: Color(0xFFA39E93)),
              ),
              Spacer(),
              Text(
                isSelected ? "Selected" : branch.distance,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: isSelected
                      ? const Color(0xFFD4AF37)
                      : const Color(0xFFA39E93),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
