.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
public _ZN14CStreamingInfo9AddToListEPS_
.text segment byte public use32 'CODE'
_ZN14CStreamingInfo9AddToListEPS_:
push ebx
mov ebx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
mov edx, ecx
sub edx, ebx
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
push esi
mov esi, edx
push edi
mov edi, dword ptr [esp + 010h]
mov edx, edi
sub edx, ebx
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov ax, word ptr [edi]
mov word ptr [ecx], ax
mov word ptr [ecx + 2], dx
mov word ptr [edi], si
movsx eax, word ptr [ecx]
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
lea ecx, [eax + eax*4]
pop edi
mov word ptr [edx + ecx*4 + 2], si
pop esi
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
