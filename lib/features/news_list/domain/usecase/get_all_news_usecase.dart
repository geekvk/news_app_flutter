import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/use_case.dart';
import '../entity/article.dart';
import '../repository/news_repository.dart';

class GetAllNewsUseCase extends UseCase<List<Article>, NoParams>{
  final NewsRepository newsRepository;

  GetAllNewsUseCase(this.newsRepository);

  @override
  Future<Either<Failure, List<Article>>> call(NoParams params) async{
   return await newsRepository.getAllNews();
  }


}