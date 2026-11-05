.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859000:byte
public _sub_508150
.text segment byte public use32 'CODE'
_sub_508150:
fld dword ptr [esp + 4]
push esi
fmul dword ptr ds:[unk_859000]
mov esi, ecx
call near ptr __ftol2
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859000]
mov word ptr [esi + 012h], ax
call near ptr __ftol2
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859000]
mov word ptr [esi + 014h], ax
call near ptr __ftol2
mov word ptr [esi + 016h], ax
pop esi
ret 0Ch
.text ends
end
