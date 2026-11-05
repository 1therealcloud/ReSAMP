.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_88c3fa:byte
extern unk_c9c0a1:byte
public _x_ismbbtype
public loc_835296
public loc_835298
public loc_83529d
.text segment byte public use32 'CODE'
_x_ismbbtype:
movzx eax, byte ptr [esp + 4]
mov cl, byte ptr [esp + 0Ch]
test byte ptr [eax + unk_c9c0a1], cl
jne short loc_83529d
cmp dword ptr [esp + 8], 0
je short loc_835296
movzx eax, word ptr [eax*2 + unk_88c3fa]
and eax, dword ptr [esp + 8]
jmp short loc_835298
loc_835296:
xor eax, eax
loc_835298:
test eax, eax
jne short loc_83529d
ret
loc_83529d:
xor eax, eax
inc eax
ret
.text ends
end
