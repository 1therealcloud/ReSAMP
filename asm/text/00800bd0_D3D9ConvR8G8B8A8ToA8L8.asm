.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvR8G8B8A8ToA8L8
.text segment byte public use32 'CODE'
_D3D9ConvR8G8B8A8ToA8L8:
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
mov eax, edx
xor edx, edx
mov dh, byte ptr [esi + 3]
pop esi
sar eax, 5
mov ecx, eax
shr ecx, 01Fh
add eax, ecx
or eax, edx
ret
db 090h,090h,090h,090h,090h
.text ends
end
