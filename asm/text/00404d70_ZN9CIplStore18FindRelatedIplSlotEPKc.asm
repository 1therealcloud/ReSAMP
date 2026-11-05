.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CIplStore11FindIplSlotEPKc:near
extern _strrchr:near
extern a_stream:byte
extern strchr:near
extern unk_858980:byte
public _ZN9CIplStore18FindRelatedIplSlotEPKc
public loc_404d98
public loc_404da0
public loc_404da7
public loc_404db3
.text segment byte public use32 'CODE'
_ZN9CIplStore18FindRelatedIplSlotEPKc:
mov eax, dword ptr [esp + 4]
sub esp, 020h
push esi
push 05Ch
push eax
call near ptr _strrchr
mov esi, eax
add esp, 8
test esi, esi
je short loc_404d98
push 02Eh
push esi
call near ptr strchr
add esp, 8
test eax, eax
jne short loc_404da0
loc_404d98:
or eax, 0FFFFFFFFh
pop esi
add esp, 020h
ret
loc_404da0:
inc esi
xor ecx, ecx
cmp esi, eax
je short loc_404db3
loc_404da7:
mov dl, byte ptr [esi]
mov byte ptr [esp + ecx*1 + 4], dl
inc ecx
inc esi
cmp esi, eax
jne short loc_404da7
loc_404db3:
mov eax, dword ptr ds:[a_stream]
mov edx, dword ptr ds:[unk_858980]
mov dword ptr [esp + ecx*1 + 4], eax
lea eax, [esp + 4]
push eax
mov dword ptr [esp + ecx*1 + 0Ch], edx
call near ptr _ZN9CIplStore11FindIplSlotEPKc
add esp, 4
pop esi
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
