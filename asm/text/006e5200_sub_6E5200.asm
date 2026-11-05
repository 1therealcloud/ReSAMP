.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859a44:byte
public _sub_6E5200
.text segment byte public use32 'CODE'
_sub_6E5200:
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859a44]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
call near ptr __ftol2
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859a44]
mov byte ptr [esi + 0Ch], al
call near ptr __ftol2
mov byte ptr [esi + 0Dh], al
mov eax, esi
pop esi
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
