.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIacos:near
extern fOne:byte
public _ZNK11CQuaternion3GetEP5RwV3dPf
.text segment byte public use32 'CODE'
_ZNK11CQuaternion3GetEP5RwV3dPf:
push esi
mov esi, ecx
fld dword ptr [esi + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
call near ptr __CIacos
fld st(0)
mov eax, dword ptr [esp + 0Ch]
fstp dword ptr [eax]
mov eax, dword ptr [esp + 8]
fsin
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [eax]
fld st(0)
fmul dword ptr [esi + 4]
fstp dword ptr [eax + 4]
fmul dword ptr [esi + 8]
pop esi
fstp dword ptr [eax + 8]
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
