import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pradhul_test/bloc/user/user_bloc.dart';
import 'package:pradhul_test/bloc/user/user_event.dart';
import 'package:pradhul_test/bloc/user/user_state.dart';
import 'package:pradhul_test/core/constants/app_assets.dart';
import 'package:pradhul_test/core/theme/app_colors.dart';
import 'package:pradhul_test/view/home/widgets/add_user_dialog.dart';
import 'package:pradhul_test/view/home/widgets/sort_bottom_sheet.dart';
import 'package:pradhul_test/view/home/widgets/user_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    final bloc = context.read<UserBloc>();
    if (bloc.state.status == UserStatus.initial) {
      bloc.add(const LoadUsersEvent());
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 150) {
      context.read<UserBloc>().add(const LoadMoreUsersEvent());
    }
  }

  Future<void> _openSortSheet(AgeFilter current) async {
    final selected = await SortBottomSheet.show(
      context,
      initialFilter: current,
    );
    if (selected != null && mounted) {
      context.read<UserBloc>().add(SortUsersEvent(selected));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.homeScaffoldBg,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(69.h),
        child: AppBar(
          backgroundColor: AppColors.homeAppBarBg,
          elevation: 0,
          automaticallyImplyLeading: false,
          titleSpacing: 16.w,
          toolbarHeight: 69.h,
          title: Row(
            children: [
              Image.asset(
                AppAssets.mapsAndFlags,
                width: 18.w,
                height: 18.w,
                fit: BoxFit.contain,
                gaplessPlayback: true,
              ),
              SizedBox(width: 6.w),
              Text(
                'Kozhikode, Kerala',
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  height: 1.0,
                  color: AppColors.background,
                ),
              ),
            ],
          ),
        ),
      ),
      body: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 44.h,
                            child: TextFormField(
                              controller: _searchController,
                              onChanged: (value) => context
                                  .read<UserBloc>()
                                  .add(SearchUsersEvent(value)),
                              style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.w400,
                                fontSize: 13.sp,
                                height: 1.0,
                                color: AppColors.black,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Search by name or phone',
                                hintStyle: GoogleFonts.montserrat(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13.sp,
                                  height: 1.0,
                                  color: AppColors.black.withValues(alpha: 0.45),
                                ),
                                prefixIcon: Padding(
                                  padding: EdgeInsets.all(12.w),
                                  child: Image.asset(
                                    AppAssets.magnifyingGlass,
                                    width: 18.w,
                                    height: 18.w,
                                    fit: BoxFit.contain,
                                    gaplessPlayback: true,
                                  ),
                                ),
                                filled: true,
                                fillColor: AppColors.homeScaffoldBg,
                                contentPadding:
                                    EdgeInsets.symmetric(vertical: 12.h),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(24.r),
                                  borderSide: BorderSide(
                                    color: AppColors.searchBorder,
                                    width: 1.w,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(24.r),
                                  borderSide: BorderSide(
                                    color: AppColors.black,
                                    width: 1.w,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        GestureDetector(
                          onTap: () => _openSortSheet(state.ageFilter),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: Image.asset(
                              AppAssets.vectorFilter,
                              width: 34.w,
                              height: 34.w,
                              fit: BoxFit.cover,
                              gaplessPlayback: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Users Lists',
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                        height: 1.0,
                        color: AppColors.black,
                      ),
                    ),
                    SizedBox(height: 8.h),
                  ],
                ),
              ),
              Expanded(child: _buildBody(context, state)),
            ],
          );
        },
      ),
      floatingActionButton: SizedBox(
        width: 56.w,
        height: 56.w,
        child: FloatingActionButton(
          onPressed: () => AddUserDialog.show(context),
          backgroundColor: AppColors.homeAppBarBg,
          shape: const CircleBorder(),
          elevation: 4,
          child: Image.asset(
            AppAssets.vectorPlus,
            width: 18.w,
            height: 18.w,
            fit: BoxFit.contain,
            gaplessPlayback: true,
          ),
        ),
      ),
    );
  }

  Widget _buildLoader() {
    return Center(
      child: SizedBox(
        width: 24.w,
        height: 24.w,
        child: CircularProgressIndicator(
          strokeWidth: 2.5.w,
          color: AppColors.homeAppBarBg,
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, UserState state) {
    if (state.status == UserStatus.loading && state.allUsers.isEmpty) {
      return _buildLoader();
    }

    if (state.status == UserStatus.error && state.allUsers.isEmpty) {
      return Center(
        child: Text(
          state.errorMessage ?? 'Something went wrong',
          textAlign: TextAlign.center,
          style: GoogleFonts.montserrat(fontSize: 13.sp),
        ),
      );
    }

    if (state.filteredUsers.isEmpty) {
      return Center(
        child: Text(
          'No users found',
          style: GoogleFonts.montserrat(
            fontWeight: FontWeight.w500,
            fontSize: 13.sp,
            color: AppColors.textPrimary,
          ),
        ),
      );
    }

    final isLoadingMore = state.status == UserStatus.loadingMore;

    return RefreshIndicator(
      color: AppColors.homeAppBarBg,
      onRefresh: () async {
        context.read<UserBloc>().add(const LoadUsersEvent(refresh: true));
      },
      child: ListView.separated(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: state.filteredUsers.length + (isLoadingMore ? 1 : 0),
        padding: EdgeInsets.fromLTRB(12.w, 4.h, 12.w, 84.h),
        separatorBuilder: (context, index) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          if (index >= state.filteredUsers.length) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: _buildLoader(),
            );
          }
          return UserCard(user: state.filteredUsers[index]);
        },
      ),
    );
  }
}
