
import 'package:bloc/bloc.dart';
import '../product_event.dart';
import '../product_state.dart';
import '../../../core/services/api_services.dart';
import '../../../core/services/api_constants.dart';
import '../../../models/product.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ApiService apiService;

  ProductBloc(this.apiService) : super(ProductInitial()) {
    on<FetchProductsEvent>(_onFetchProducts);
  }

  Future<void> _onFetchProducts(
       event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      final response = await apiService.get(ApiConstants.productsEndpoint);
      if (response?.statusCode == 200) {
        final List<dynamic> data = response?.data;
        final products = data.map((json) => Product.fromJson(json)).toList();
        emit(ProductLoaded(products));
      } else {
        emit(ProductError("Failed to load products"));
      }
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
