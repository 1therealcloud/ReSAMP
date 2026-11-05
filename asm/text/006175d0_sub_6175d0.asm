.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_617080:near
extern unk_8d2bd1:byte
public sub_6175d0
public loc_617607
public loc_617621
public loc_61763b
.text segment byte public use32 'CODE'
sub_6175d0:
mov al, byte ptr ds:[unk_8d2bd1]
sub esp, 0Ch
test al, al
push esi
mov esi, ecx
jne short loc_61763b
lea eax, [esp + 4]
push eax
lea ecx, [esi + 010h]
push ecx
call near ptr sub_617080
mov al, byte ptr [esp + 01Ch]
add esp, 8
test al, al
je short loc_617607
mov edx, dword ptr [esp + 4]
mov eax, edx
mov dword ptr [esi + 088h], edx
mov dword ptr [esi + 07Ch], eax
loc_617607:
mov al, byte ptr [esp + 018h]
test al, al
je short loc_617621
mov ecx, dword ptr [esp + 8]
mov edx, ecx
mov dword ptr [esi + 08Ch], ecx
mov dword ptr [esi + 080h], edx
loc_617621:
mov al, byte ptr [esp + 01Ch]
test al, al
je short loc_61763b
mov eax, dword ptr [esp + 0Ch]
mov ecx, eax
mov dword ptr [esi + 090h], eax
mov dword ptr [esi + 084h], ecx
loc_61763b:
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
