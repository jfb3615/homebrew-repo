class Hackathon2026 < Formula
  desc "Argon thermodynamics by students in Computational Physics at the U. of Pittsburgh"
  homepage "https://github.com/jfb3615/HACKATHON2026"
  url "https://github.com/jfb3615/HACKATHON2026/archive/refs/tags/HACKATHON2026-1.0.tar.gz"
  sha256 "793f1a68a4e5ed0a801054ca439da1b5112fe4048a7eea738f35d166fa3f73c5"
  depends_on 'qat'
  depends_on 'qt' 
  depends_on 'eigen' 
  depends_on 'gsl' 
  depends_on 'hdf5' 
  depends_on 'pkg-config' 
  depends_on 'openmpi' 
  depends_on 'coin3d'
  depends_on "cmake" => :build


  def install
    mkdir "build" do
      system "cmake", "..", *std_cmake_args
      system "make"
      system "make", "install"
    end    
  end
 
#  bottle do
#    root_url "https://qat.pitt.edu/Bottles"
#    sha256 arm64_monterey: "17375fa42029522fb64e482abd2aa41e15cf38c0ad549d2fb041a44402a7878e"
#  end

  
#  def test 
#  bin/"testprogram"
#  end   

 
end
