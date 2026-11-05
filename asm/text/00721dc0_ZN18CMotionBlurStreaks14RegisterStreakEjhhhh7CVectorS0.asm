.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CBrightLights13aBrightLightsE:byte
extern _ZN18CMotionBlurStreaks8aStreaksE:byte
extern unk_c7ca0c:byte
extern unk_c7ca0d:byte
extern unk_c7ca0e:byte
extern unk_c7ca0f:byte
extern unk_c7ca10:byte
extern unk_c7ca34:byte
extern unk_c7ca58:byte
extern unk_c7ca59:byte
public _ZN18CMotionBlurStreaks14RegisterStreakEjhhhh7CVectorS0_
public loc_721dd0
public loc_721de6
public loc_721df8
public loc_721e61
.text segment byte public use32 'CODE'
_ZN18CMotionBlurStreaks14RegisterStreakEjhhhh7CVectorS0_:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
mov eax, offset _ZN18CMotionBlurStreaks8aStreaksE
jmp short loc_721dd0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_721dd0:
cmp dword ptr [eax], edx
je short loc_721df8
add eax, 054h
inc ecx
cmp eax, offset _ZN13CBrightLights13aBrightLightsE
jl short loc_721dd0
xor eax, eax
mov ecx, offset _ZN18CMotionBlurStreaks8aStreaksE
loc_721de6:
cmp dword ptr [ecx], 0
je short loc_721e61
add ecx, 054h
inc eax
cmp ecx, offset _ZN13CBrightLights13aBrightLightsE
jl short loc_721de6
ret
loc_721df8:
mov dl, byte ptr [esp + 0Ch]
mov eax, ecx
mov cl, byte ptr [esp + 8]
imul eax, eax, 054h
mov byte ptr [eax + unk_c7ca0c], cl
mov cl, byte ptr [esp + 010h]
mov byte ptr [eax + unk_c7ca0d], dl
mov dl, byte ptr [esp + 014h]
mov byte ptr [eax + unk_c7ca0e], cl
mov byte ptr [eax + unk_c7ca0f], dl
mov edx, dword ptr [esp + 018h]
lea ecx, [eax + unk_c7ca10]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 024h]
lea ecx, [eax + unk_c7ca34]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 8], edx
mov byte ptr [eax + unk_c7ca58], 1
ret
loc_721e61:
mov cl, byte ptr [esp + 8]
imul eax, eax, 054h
mov dword ptr [eax + _ZN18CMotionBlurStreaks8aStreaksE], edx
mov dl, byte ptr [esp + 0Ch]
mov byte ptr [eax + unk_c7ca0c], cl
mov cl, byte ptr [esp + 010h]
mov byte ptr [eax + unk_c7ca0d], dl
mov dl, byte ptr [esp + 014h]
mov byte ptr [eax + unk_c7ca0e], cl
mov byte ptr [eax + unk_c7ca0f], dl
mov edx, dword ptr [esp + 018h]
lea ecx, [eax + unk_c7ca10]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 024h]
lea ecx, [eax + unk_c7ca34]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 02Ch]
mov byte ptr [eax + unk_c7ca58], 1
lea eax, [eax + unk_c7ca59]
mov dword ptr [ecx + 8], edx
mov word ptr [eax], 0
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
