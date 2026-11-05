.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ehhhh:near
public _ZN11CHudColours7GetRGBAEh
.text segment byte public use32 'CODE'
_ZN11CHudColours7GetRGBAEh:
movzx eax, byte ptr [esp + 8]
lea eax, [ecx + eax*4]
xor ecx, ecx
mov cl, byte ptr [eax + 3]
xor edx, edx
mov dl, byte ptr [eax + 2]
push esi
mov esi, dword ptr [esp + 8]
push ecx
xor ecx, ecx
mov cl, byte ptr [eax + 1]
push edx
xor edx, edx
mov dl, byte ptr [eax]
push ecx
mov ecx, esi
push edx
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
