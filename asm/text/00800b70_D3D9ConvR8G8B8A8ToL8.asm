.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvR8G8B8A8ToL8
.text segment byte public use32 'CODE'
_D3D9ConvR8G8B8A8ToL8:
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
mov al, byte ptr [esi + 1]
lea ecx, [eax*8]
sub ecx, eax
lea edx, [eax + ecx*4]
lea ecx, [eax + edx*2]
xor eax, eax
mov al, byte ptr [esi + 2]
lea edx, [eax + eax*4]
lea eax, [eax + edx*2]
xor edx, edx
mov dl, byte ptr [esi]
add ecx, eax
imul edx, edx, 01Eh
add ecx, edx
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov eax, edx
xor ecx, ecx
mov cl, byte ptr [esi + 3]
pop esi
shr eax, 01Fh
add edx, eax
mov eax, 080808081h
imul edx, ecx
mul edx
mov eax, edx
shr eax, 7
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
