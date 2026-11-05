.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c14SetTilesStatusEiiiiih:near
extern _ZN10Interior_c16Office_PlaceDeskEiiiihi:near
public _ZN10Interior_c20Office_PlaceDeskQuadEiiii
.text segment byte public use32 'CODE'
_ZN10Interior_c20Office_PlaceDeskQuadEiiii:
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
push eax
push 0
push 046h
push 2
lea ebx, [edi - 2]
push ebx
push ebp
mov esi, ecx
call near ptr _ZN10Interior_c16Office_PlaceDeskEiiiihi
mov ecx, dword ptr [esp + 020h]
push ecx
push 0
push 046h
push 0
push edi
push ebp
mov ecx, esi
call near ptr _ZN10Interior_c16Office_PlaceDeskEiiiihi
mov edx, dword ptr [esp + 020h]
push edx
push 0
push 046h
push 0
lea eax, [ebp - 2]
push edi
push eax
mov ecx, esi
call near ptr _ZN10Interior_c16Office_PlaceDeskEiiiihi
mov eax, dword ptr [esp + 020h]
push eax
push 0
push 046h
push 2
push ebx
lea eax, [ebp - 2]
push eax
mov ecx, esi
call near ptr _ZN10Interior_c16Office_PlaceDeskEiiiihi
push 0
push 3
push 1
push 6
lea ecx, [edi - 3]
push ecx
lea eax, [ebp - 3]
push eax
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
push 0
push 3
push 1
push 6
add edi, 2
push edi
lea edi, [ebp - 3]
push edi
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
push 0
push 3
push 4
push 1
push ebx
push edi
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
push 0
push 3
push 4
push 1
push ebx
add ebp, 2
push ebp
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
pop edi
pop esi
pop ebp
mov eax, 6
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
