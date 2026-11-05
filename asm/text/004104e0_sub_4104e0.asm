.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN5CGame8currAreaE:byte
extern _ZN9CColStore12ms_pQuadTreeE:byte
extern sub_4103d0:near
extern sub_410470:near
extern sub_5529f0:near
extern unk_965554:byte
public sub_4104e0
public loc_4104ff
public loc_410504
public loc_410539
.text segment byte public use32 'CODE'
sub_4104e0:
mov eax, dword ptr [esp + 8]
sub esp, 8
cmp eax, -1
jne short loc_410504
push eax
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_4104ff
movzx eax, byte ptr [eax + 02Fh]
jmp short loc_410504
loc_4104ff:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
loc_410504:
cmp eax, dword ptr ds:[_ZN5CGame8currAreaE]
mov dword ptr ds:[unk_965554], eax
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp], ecx
mov ecx, dword ptr ds:[_ZN9CColStore12ms_pQuadTreeE]
mov dword ptr [esp + 4], edx
lea eax, [esp]
jne short loc_410539
push offset sub_4103d0
push eax
call near ptr sub_5529f0
add esp, 8
ret
loc_410539:
push offset sub_410470
push eax
call near ptr sub_5529f0
add esp, 8
ret
db 0BAh,076h,090h,090h,090h,090h,090h,090h
.text ends
end
