import Alamofire
import Foundation


struct Response<T:Codable>:Codable{
    var status : String?
    var statsCode: String?
    var message : String?
    var response :T?
    var isSucess : Bool{
        return statsCode == "200" && status?.lowercased() == "sucess"
    }
}


struct ApiManager {
    static let shared = ApiManager()
    private init(){}
    
    func fetchApi<T: Codable>(url: String, parameters: [String: Any] = [:], method: HTTPMethod, header: HTTPHeaders? = ["Content-Type": "application/json"]) async throws -> T {
        print("\n---------- API REQUEST ----------")
        print("url: \(url)")
        print("method: \(method)")
        print("parameters: \(parameters)")
        print("header : \(header)")
        
        return try await withCheckedThrowingContinuation { continuation in
            Alamofire.request(url,
                              method: method,
                              parameters: parameters,
                              encoding: URLEncoding.default,
                              headers: header)
            .responseData { response in
                switch response.result {
                case .success(let data):
                    if let jsonData = String(data: data, encoding: .utf8){
                        print("---------- Json Response -----------")
                        print("Response : \(jsonData) ")
                        print("-------------------------------------")
                    }
                    do {
                        let decoded = try JSONDecoder().decode(T.self, from: data)
                        continuation.resume(returning: decoded)
                        print("Response : \(decoded)")
                        
                    } catch let decodingError {
                        print("Decoding Error: \(decodingError)")
                        continuation.resume(throwing: decodingError)
                    }
                case .failure(let networkError):
                    continuation.resume(throwing: networkError)
                }
            }
        }
    }
    
    func fetchApi1<T: Codable>(url: String, parameters: [String: Any] = [:], method: HTTPMethod, header: HTTPHeaders? = ["Content-Type": "application/json"]) async throws -> T {
        
        print("\n---------- API REQUEST ----------")
        print("url: \(url)")
        print("method: \(method)")
        print("parameters: \(parameters)")
        print("header : \(String(describing: header))")
        
        return try await withCheckedThrowingContinuation { continuation in
            Alamofire.request(url,
                              method: method,
                              parameters: parameters,
                              encoding:method == .get ? URLEncoding.default : JSONEncoding.default,
                              headers: header)
            .responseData { response in
                switch response.result {
                case .success(let data):
                    if let jsonString = String(data: data, encoding: .utf8) {
                            print("----------  RESPONSE ----------")
                            print(jsonString)
                            print("-----------------------------------")
                        }
                    do {
                        let decoded = try JSONDecoder().decode(T.self, from: data)
                        continuation.resume(returning: decoded)
                        
                    } catch let decodingError {
                        print("Decoding Error: \(decodingError)")
                        continuation.resume(throwing: decodingError)
                    }
                case .failure(let networkError):
                    continuation.resume(throwing: networkError)
                }
            }
        }
    }
}
