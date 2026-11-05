.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern dummy_655EA0:near
public CTask_86F1F4__m1C
public loc_657a71
public loc_657a77
public loc_657aa2
public loc_657aab
.text segment byte public use32 'CODE'
CTask_86F1F4__m1C:
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Ch]
test al, al
jne short loc_657a71
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_657a77
loc_657a71:
mov al, 1
pop esi
ret 4
loc_657a77:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
jne short loc_657aab
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 2
push edi
mov edi, dword ptr [esp + 0Ch]
jne short loc_657aa2
push 0
push 0
push 0
push 03F800000h
push 0
push 04Ah
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_657aa2:
push edi
mov ecx, esi
call near ptr dummy_655EA0
pop edi
loc_657aab:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
