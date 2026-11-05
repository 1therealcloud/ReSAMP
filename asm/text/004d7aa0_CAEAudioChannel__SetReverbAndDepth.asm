.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859340:byte
extern unk_85efdc:byte
extern unk_8ac198:byte
extern unk_b60660:byte
public CAEAudioChannel__SetReverbAndDepth
public loc_4d7b2f
public loc_4d7b3d
.text segment byte public use32 'CODE'
CAEAudioChannel__SetReverbAndDepth:
push ecx
mov eax, dword ptr [esp + 0Ch]
imul eax, eax, 064h
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [ecx + 8]
push ebx
xor bl, bl
test eax, eax
je near ptr loc_4d7b3d
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_4d7b3d
cmp byte ptr ds:[unk_b60660], 1
jne short loc_4d7b3d
lea edx, [esp + 010h]
push edx
push offset unk_859340
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx]
test eax, eax
jl short loc_4d7b3d
movsx edx, byte ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax]
push 4
lea edx, [edx*4 + unk_8ac198]
push edx
push 0
push 0
push 2
push offset unk_85efdc
push eax
call dword ptr [ecx + 010h]
test eax, eax
jl short loc_4d7b2f
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax]
push 4
lea edx, [esp + 8]
push edx
push 0
push 0
push 5
push offset unk_85efdc
push eax
call dword ptr [ecx + 010h]
test eax, eax
jl short loc_4d7b2f
mov bl, 1
loc_4d7b2f:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_4d7b3d
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4d7b3d:
mov al, bl
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
