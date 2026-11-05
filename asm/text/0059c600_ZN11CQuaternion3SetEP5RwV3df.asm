.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public _ZN11CQuaternion3SetEP5RwV3df
.text segment byte public use32 'CODE'
_ZN11CQuaternion3SetEP5RwV3df:
fld dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b8c]
fld st(0)
fsin
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [ecx]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [ecx + 4]
fmul dword ptr [eax + 8]
fstp dword ptr [ecx + 8]
fcos
fstp dword ptr [ecx + 0Ch]
ret 8
db 090h,090h
.text ends
end
