.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwRasterRegisterPlugin:near
extern __RwD3D9RasterExtOffset:byte
extern __rwD3D9PixelFormatInfo:byte
extern _rwD3D9RasterCtor:near
extern _rwD3D9RasterDtor:near
extern unk_b4e830:byte
extern unk_b4e831:byte
extern unk_b4e832:byte
extern unk_b4e834:byte
extern unk_b4e835:byte
extern unk_b4e836:byte
extern unk_b4e838:byte
extern unk_b4e839:byte
extern unk_b4e83a:byte
extern unk_b4e83c:byte
extern unk_b4e83d:byte
extern unk_b4e83e:byte
extern unk_b4e840:byte
extern unk_b4e841:byte
extern unk_b4e842:byte
extern unk_b4e844:byte
extern unk_b4e845:byte
extern unk_b4e846:byte
extern unk_b4e848:byte
extern unk_b4e849:byte
extern unk_b4e84a:byte
extern unk_b4e84c:byte
extern unk_b4e84d:byte
extern unk_b4e84e:byte
extern unk_b4e850:byte
extern unk_b4e851:byte
extern unk_b4e852:byte
extern unk_b4e854:byte
extern unk_b4e855:byte
extern unk_b4e856:byte
extern unk_b4e858:byte
extern unk_b4e859:byte
extern unk_b4e85a:byte
extern unk_b4e85c:byte
extern unk_b4e85d:byte
extern unk_b4e85e:byte
extern unk_b4e860:byte
extern unk_b4e861:byte
extern unk_b4e862:byte
extern unk_b4e864:byte
extern unk_b4e865:byte
extern unk_b4e866:byte
extern unk_b4e868:byte
extern unk_b4e869:byte
extern unk_b4e86a:byte
extern unk_b4e86c:byte
extern unk_b4e86d:byte
extern unk_b4e86e:byte
extern unk_b4e870:byte
extern unk_b4e871:byte
extern unk_b4e872:byte
extern unk_b4e880:byte
extern unk_b4e881:byte
extern unk_b4e882:byte
extern unk_b4e884:byte
extern unk_b4e885:byte
extern unk_b4e886:byte
extern unk_b4e8a8:byte
extern unk_b4e8a9:byte
extern unk_b4e8aa:byte
extern unk_b4e8ac:byte
extern unk_b4e8ad:byte
extern unk_b4e8ae:byte
extern unk_b4e8b0:byte
extern unk_b4e8b1:byte
extern unk_b4e8b2:byte
extern unk_b4e8d0:byte
extern unk_b4e8d1:byte
extern unk_b4e8d2:byte
extern unk_b4e8d4:byte
extern unk_b4e8d5:byte
extern unk_b4e8d6:byte
extern unk_b4e8d8:byte
extern unk_b4e8d9:byte
extern unk_b4e8da:byte
extern unk_b4e8dc:byte
extern unk_b4e8dd:byte
extern unk_b4e8de:byte
extern unk_b4e8e0:byte
extern unk_b4e8e1:byte
extern unk_b4e8e2:byte
extern unk_b4e8ec:byte
extern unk_b4e8ed:byte
extern unk_b4e8ee:byte
extern unk_b4e8f8:byte
extern unk_b4e8f9:byte
extern unk_b4e8fa:byte
extern unk_b4e8fc:byte
extern unk_b4e8fd:byte
extern unk_b4e8fe:byte
extern unk_b4e904:byte
extern unk_b4e905:byte
extern unk_b4e906:byte
extern unk_b4e90c:byte
extern unk_b4e90d:byte
extern unk_b4e90e:byte
extern unk_b4e914:byte
extern unk_b4e915:byte
extern unk_b4e916:byte
extern unk_b4e91c:byte
extern unk_b4e91d:byte
extern unk_b4e91e:byte
extern unk_b4e920:byte
extern unk_b4e921:byte
extern unk_b4e922:byte
extern unk_b4e924:byte
extern unk_b4e925:byte
extern unk_b4e926:byte
extern unk_b4e928:byte
extern unk_b4e929:byte
extern unk_b4e92a:byte
extern unk_b4e92c:byte
extern unk_b4e92d:byte
extern unk_b4e92e:byte
extern unk_b4e998:byte
extern unk_b4e999:byte
extern unk_b4e99a:byte
extern unk_b4e99c:byte
extern unk_b4e99d:byte
extern unk_b4e99e:byte
extern unk_b4e9a0:byte
extern unk_b4e9a1:byte
extern unk_b4e9a2:byte
extern unk_b4e9a4:byte
extern unk_b4e9a5:byte
extern unk_b4e9a6:byte
extern unk_b4e9a8:byte
extern unk_b4e9a9:byte
extern unk_b4e9aa:byte
extern unk_b4e9ac:byte
extern unk_b4e9ad:byte
extern unk_b4e9ae:byte
extern unk_b4e9b0:byte
extern unk_b4e9b1:byte
extern unk_b4e9b2:byte
extern unk_b4e9b4:byte
extern unk_b4e9b5:byte
extern unk_b4e9b6:byte
public __rwD3D9RasterPluginAttach
public loc_4c9ada
.text segment byte public use32 'CODE'
__rwD3D9RasterPluginAttach:
push ebx
xor ebx, ebx
push ebx
push offset _rwD3D9RasterDtor
push offset _rwD3D9RasterCtor
push 040Ch
push 024h
call near ptr _RwRasterRegisterPlugin
add esp, 014h
cmp eax, ebx
mov dword ptr ds:[__RwD3D9RasterExtOffset], eax
jge short loc_4c9ada
xor eax, eax
pop ebx
ret
loc_4c9ada:
mov dl, 010h
push esi
push edi
xor eax, eax
mov ecx, 080h
mov edi, offset __rwD3D9PixelFormatInfo
rep stosd
mov eax, 1
mov cl, 020h
mov byte ptr ds:[unk_b4e830], bl
mov byte ptr ds:[unk_b4e831], 018h
mov word ptr ds:[unk_b4e832], bx
mov byte ptr ds:[unk_b4e834], al
mov byte ptr ds:[unk_b4e835], cl
mov word ptr ds:[unk_b4e836], 0500h
mov byte ptr ds:[unk_b4e838], bl
mov byte ptr ds:[unk_b4e839], cl
mov word ptr ds:[unk_b4e83a], 0600h
mov byte ptr ds:[unk_b4e83c], bl
mov byte ptr ds:[unk_b4e83d], dl
mov word ptr ds:[unk_b4e83e], 0200h
mov byte ptr ds:[unk_b4e840], bl
mov byte ptr ds:[unk_b4e841], dl
mov word ptr ds:[unk_b4e842], 0A00h
mov byte ptr ds:[unk_b4e844], al
mov byte ptr ds:[unk_b4e845], dl
mov word ptr ds:[unk_b4e846], 0100h
mov byte ptr ds:[unk_b4e848], al
mov byte ptr ds:[unk_b4e849], dl
mov word ptr ds:[unk_b4e84a], 0300h
mov byte ptr ds:[unk_b4e84c], bl
mov byte ptr ds:[unk_b4e84d], 8
mov word ptr ds:[unk_b4e84e], bx
mov byte ptr ds:[unk_b4e850], al
mov byte ptr ds:[unk_b4e851], 8
mov word ptr ds:[unk_b4e852], bx
mov byte ptr ds:[unk_b4e854], al
mov byte ptr ds:[unk_b4e855], dl
mov word ptr ds:[unk_b4e856], bx
mov byte ptr ds:[unk_b4e858], bl
mov byte ptr ds:[unk_b4e859], dl
mov word ptr ds:[unk_b4e85a], bx
mov byte ptr ds:[unk_b4e85c], al
mov byte ptr ds:[unk_b4e85d], cl
mov word ptr ds:[unk_b4e85e], bx
mov byte ptr ds:[unk_b4e860], al
mov byte ptr ds:[unk_b4e861], cl
mov word ptr ds:[unk_b4e862], bx
mov byte ptr ds:[unk_b4e864], bl
mov byte ptr ds:[unk_b4e865], cl
mov word ptr ds:[unk_b4e866], bx
mov byte ptr ds:[unk_b4e868], bl
mov byte ptr ds:[unk_b4e869], cl
mov word ptr ds:[unk_b4e86a], bx
mov byte ptr ds:[unk_b4e86c], al
mov byte ptr ds:[unk_b4e86d], cl
mov word ptr ds:[unk_b4e86e], bx
mov byte ptr ds:[unk_b4e870], al
mov byte ptr ds:[unk_b4e871], 040h
mov word ptr ds:[unk_b4e872], bx
mov byte ptr ds:[unk_b4e880], al
mov byte ptr ds:[unk_b4e881], dl
mov word ptr ds:[unk_b4e882], bx
mov byte ptr ds:[unk_b4e884], bl
mov byte ptr ds:[unk_b4e885], 8
mov word ptr ds:[unk_b4e886], 02000h
mov byte ptr ds:[unk_b4e8a8], bl
mov byte ptr ds:[unk_b4e8a9], 8
mov word ptr ds:[unk_b4e8aa], 0400h
mov byte ptr ds:[unk_b4e8ac], al
mov byte ptr ds:[unk_b4e8ad], dl
mov word ptr ds:[unk_b4e8ae], bx
mov byte ptr ds:[unk_b4e8b0], al
mov byte ptr ds:[unk_b4e8b1], 8
mov word ptr ds:[unk_b4e8b2], bx
mov byte ptr ds:[unk_b4e8d0], bl
mov byte ptr ds:[unk_b4e8d1], dl
mov word ptr ds:[unk_b4e8d2], bx
mov byte ptr ds:[unk_b4e8d4], bl
mov byte ptr ds:[unk_b4e8d5], dl
mov word ptr ds:[unk_b4e8d6], bx
mov esi, 0900h
mov edi, 0700h
mov word ptr ds:[unk_b4e8fa], di
mov word ptr ds:[unk_b4e906], di
mov word ptr ds:[unk_b4e922], di
pop edi
mov word ptr ds:[unk_b4e8fe], si
mov word ptr ds:[unk_b4e90e], si
mov word ptr ds:[unk_b4e916], si
mov word ptr ds:[unk_b4e91e], si
mov word ptr ds:[unk_b4e92a], si
mov word ptr ds:[unk_b4e92e], si
pop esi
mov byte ptr ds:[unk_b4e8d8], bl
mov word ptr ds:[unk_b4e8da], bx
mov byte ptr ds:[unk_b4e8dc], bl
mov word ptr ds:[unk_b4e8de], bx
mov byte ptr ds:[unk_b4e8e0], bl
mov word ptr ds:[unk_b4e8e2], bx
mov word ptr ds:[unk_b4e8ee], bx
mov byte ptr ds:[unk_b4e8f8], bl
mov byte ptr ds:[unk_b4e8fc], bl
mov byte ptr ds:[unk_b4e904], bl
mov byte ptr ds:[unk_b4e90c], bl
mov byte ptr ds:[unk_b4e914], bl
mov byte ptr ds:[unk_b4e91c], bl
mov byte ptr ds:[unk_b4e920], bl
mov byte ptr ds:[unk_b4e928], bl
mov byte ptr ds:[unk_b4e92c], bl
mov byte ptr ds:[unk_b4e924], bl
mov word ptr ds:[unk_b4e926], bx
mov byte ptr ds:[unk_b4e998], bl
mov word ptr ds:[unk_b4e99a], bx
mov byte ptr ds:[unk_b4e99c], bl
mov word ptr ds:[unk_b4e99e], bx
mov byte ptr ds:[unk_b4e9a0], bl
mov word ptr ds:[unk_b4e9a2], bx
mov word ptr ds:[unk_b4e9a6], bx
mov byte ptr ds:[unk_b4e9a8], bl
mov word ptr ds:[unk_b4e9aa], bx
mov byte ptr ds:[unk_b4e9ac], bl
mov word ptr ds:[unk_b4e9ae], bx
mov word ptr ds:[unk_b4e9b2], bx
mov byte ptr ds:[unk_b4e9b4], bl
mov word ptr ds:[unk_b4e9b6], bx
mov byte ptr ds:[unk_b4e8d9], cl
mov byte ptr ds:[unk_b4e8dd], cl
mov byte ptr ds:[unk_b4e8e1], cl
mov byte ptr ds:[unk_b4e8ec], al
mov byte ptr ds:[unk_b4e8ed], cl
mov byte ptr ds:[unk_b4e8f9], dl
mov byte ptr ds:[unk_b4e8fd], cl
mov byte ptr ds:[unk_b4e905], dl
mov byte ptr ds:[unk_b4e90d], cl
mov byte ptr ds:[unk_b4e915], cl
mov byte ptr ds:[unk_b4e91d], cl
mov byte ptr ds:[unk_b4e921], dl
mov byte ptr ds:[unk_b4e929], cl
mov byte ptr ds:[unk_b4e92d], cl
mov byte ptr ds:[unk_b4e925], dl
mov byte ptr ds:[unk_b4e999], 040h
mov byte ptr ds:[unk_b4e99d], dl
mov byte ptr ds:[unk_b4e9a1], cl
mov byte ptr ds:[unk_b4e9a4], al
mov byte ptr ds:[unk_b4e9a5], 040h
mov byte ptr ds:[unk_b4e9a9], cl
mov byte ptr ds:[unk_b4e9ad], 040h
mov byte ptr ds:[unk_b4e9b0], al
mov byte ptr ds:[unk_b4e9b1], 080h
mov byte ptr ds:[unk_b4e9b5], dl
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
