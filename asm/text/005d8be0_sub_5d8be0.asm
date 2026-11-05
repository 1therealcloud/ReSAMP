.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern sniperZoomValue:byte
extern unk_859000:byte
public sub_5d8be0
.text segment byte public use32 'CODE'
sub_5d8be0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
fld dword ptr [edi]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov esi, dword ptr [esp + 010h]
mov byte ptr [esi], al
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov byte ptr [esi + 1], al
fld dword ptr [edi + 8]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov byte ptr [esi + 2], al
fld dword ptr [edi + 0Ch]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov byte ptr [esi + 3], al
fld dword ptr [edi + 010h]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 4], al
mov eax, dword ptr [edi + 014h]
pop edi
mov dword ptr [esi + 8], eax
mov word ptr [esi + 6], 0
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
