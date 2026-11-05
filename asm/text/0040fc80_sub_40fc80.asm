.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_40fc80
.text segment byte public use32 'CODE'
sub_40fc80:
push esi
mov eax, ecx
mov ecx, dword ptr [esp + 8]
push edi
mov edx, ecx
mov edi, dword ptr [edx]
mov esi, eax
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
lea edx, [ecx + 010h]
mov edi, dword ptr [edx]
lea esi, [eax + 010h]
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
lea edx, [ecx + 020h]
mov di, word ptr [edx]
lea esi, [eax + 020h]
mov word ptr [esi], di
mov dl, byte ptr [edx + 2]
mov byte ptr [esi + 2], dl
lea edx, [ecx + 023h]
mov di, word ptr [edx]
lea esi, [eax + 023h]
mov word ptr [esi], di
mov dl, byte ptr [edx + 2]
mov byte ptr [esi + 2], dl
mov ecx, dword ptr [ecx + 028h]
pop edi
mov dword ptr [eax + 028h], ecx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
