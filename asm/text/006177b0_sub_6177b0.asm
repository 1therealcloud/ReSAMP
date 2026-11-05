.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c9RemoveAllEv:near
extern sub_617490:near
public sub_6177b0
.text segment byte public use32 'CODE'
sub_6177b0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 0Ch], eax
mov edx, eax
push edi
mov edi, dword ptr [edx]
lea ecx, [esi + 010h]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edi
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
add eax, 010h
mov edx, dword ptr [eax]
lea ecx, [esi + 020h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
lea ecx, [esi + 030h]
mov dword ptr [esi + 02Ch], 0
call near ptr _ZN6List_c9RemoveAllEv
mov ecx, esi
call near ptr sub_617490
pop edi
mov dword ptr [esi + 094h], 03F800000h
mov al, 1
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
