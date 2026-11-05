.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_711280:near
extern unk_c6a168:byte
extern unk_c6a16c:byte
public _sub_7116E0
public loc_7116f5
public loc_711700
public loc_711720
public loc_711723
.text segment byte public use32 'CODE'
_sub_7116E0:
mov al, byte ptr [esp + 0Ch]
test al, al
mov ecx, dword ptr [esp + 4]
je short loc_711700
mov eax, dword ptr ds:[unk_c6a16c]
test eax, eax
je short loc_711700
loc_7116f5:
cmp dword ptr [eax], ecx
je short loc_711723
mov eax, dword ptr [eax + 014h]
test eax, eax
jne short loc_7116f5
loc_711700:
push esi
mov esi, dword ptr ds:[unk_c6a168]
test esi, esi
je short loc_711720
mov eax, dword ptr [esp + 0Ch]
push eax
push ecx
mov ecx, esi
call near ptr sub_711280
test eax, eax
je short loc_711720
mov eax, esi
pop esi
ret
loc_711720:
xor eax, eax
pop esi
loc_711723:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
