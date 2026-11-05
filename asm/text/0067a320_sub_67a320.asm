.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern _ZNK4CPed8IsPlayerEv:near
public sub_67a320
public loc_67a35d
public loc_67a376
.text segment byte public use32 'CODE'
sub_67a320:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_67a376
movsx eax, byte ptr [edi + 0Dh]
sub eax, 2
je short loc_67a35d
dec eax
jne short loc_67a376
push 0
push 0
push 0
push 03F800000h
push 0
push 0163h
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
ret 4
loc_67a35d:
push 0
push 0
push 0
push 03F800000h
push 0
push 0162h
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_67a376:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
