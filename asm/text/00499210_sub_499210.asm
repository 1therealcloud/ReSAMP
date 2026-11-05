.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858b90:byte
public _sub_499210
.text segment byte public use32 'CODE'
_sub_499210:
fld dword ptr [esp + 4]
push esi
fmul dword ptr ds:[unk_858b90]
mov esi, ecx
call near ptr __ftol2
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + 018h], ax
call near ptr __ftol2
mov word ptr [esi + 01Ah], ax
pop esi
ret 8
db 090h,090h,090h
.text ends
end
