.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ehhhh:near
public _ZN11CHudColours6GetRGBEhh
.text segment byte public use32 'CODE'
_ZN11CHudColours6GetRGBEhh:
movzx eax, byte ptr [esp + 8]
lea eax, [ecx + eax*4]
mov ecx, dword ptr [esp + 0Ch]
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
ret 0Ch
.text ends
end
