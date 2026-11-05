.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvR8G8B8A8ToL16
.text segment byte public use32 'CODE'
_D3D9ConvR8G8B8A8ToL16:
mov edx, dword ptr [esp + 4]
xor eax, eax
push esi
mov al, byte ptr [edx + 1]
lea ecx, [eax*8]
sub ecx, eax
lea ecx, [eax + ecx*4]
lea ecx, [eax + ecx*2]
xor eax, eax
mov al, byte ptr [edx + 2]
lea esi, [eax + eax*4]
lea eax, [eax + esi*2]
pop esi
add ecx, eax
xor eax, eax
mov al, byte ptr [edx]
imul eax, eax, 01Eh
add ecx, eax
xor eax, eax
mov al, byte ptr [edx + 3]
imul ecx, eax
mov eax, 0291EE171h
imul ecx
sar edx, 0Ch
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov eax, edx
shl eax, 8
sub eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
