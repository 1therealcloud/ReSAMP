.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommand__m18:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
public CEventPlayerCommandToGroup__m18
public loc_4b2543
public loc_4b2550
public loc_4b2565
public loc_4b2572
.text segment byte public use32 'CODE'
CEventPlayerCommandToGroup__m18:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr CEventPlayerCommand__m18
test al, al
jne short loc_4b2543
pop esi
ret 4
loc_4b2543:
push edi
lea edi, [esi + 8]
xor esi, esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4b2550:
push esi
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
test eax, eax
je short loc_4b2565
test byte ptr [eax + 0474h], 020h
je short loc_4b2572
loc_4b2565:
inc esi
cmp esi, 7
jl short loc_4b2550
pop edi
xor al, al
pop esi
ret 4
loc_4b2572:
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
