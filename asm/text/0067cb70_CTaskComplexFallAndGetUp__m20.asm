.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_678900:near
public CTaskComplexFallAndGetUp__m20
public loc_67cb9b
public loc_67cbac
.text segment byte public use32 'CODE'
CTaskComplexFallAndGetUp__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 0CDh
je short loc_67cb9b
sub eax, 2
jne short loc_67cbac
push 0CDh
mov ecx, esi
call near ptr sub_678900
pop edi
pop esi
ret 4
loc_67cb9b:
push 0516h
mov ecx, esi
call near ptr sub_678900
pop edi
pop esi
ret 4
loc_67cbac:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
