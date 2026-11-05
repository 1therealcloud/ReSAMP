.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858c54:byte
public sub_4e78e0
public loc_4e78fc
public loc_4e790d
.text segment byte public use32 'CODE'
sub_4e78e0:
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_4e790d
mov eax, dword ptr [esp + 8]
fild dword ptr [esp + 8]
test eax, eax
jge short loc_4e78fc
fadd dword ptr ds:[unk_858c54]
loc_4e78fc:
fmul dword ptr [esi + 0C0h]
call near ptr __ftol2
mov dword ptr [esi + 0A0h], eax
loc_4e790d:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
