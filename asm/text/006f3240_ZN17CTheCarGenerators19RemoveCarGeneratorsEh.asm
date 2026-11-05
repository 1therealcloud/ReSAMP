.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTheCarGenerators18NumOfCarGeneratorsE:byte
extern unk_c27aec:byte
extern unk_c2b96c:byte
public _ZN17CTheCarGenerators19RemoveCarGeneratorsEh
public loc_6f3250
public loc_6f325c
.text segment byte public use32 'CODE'
_ZN17CTheCarGenerators19RemoveCarGeneratorsEh:
mov dl, byte ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN17CTheCarGenerators18NumOfCarGeneratorsE]
mov eax, offset unk_c27aec
nop
loc_6f3250:
cmp byte ptr [eax], dl
jne short loc_6f325c
mov byte ptr [eax + 1], 0
mov byte ptr [eax], 0
dec ecx
loc_6f325c:
add eax, 020h
cmp eax, offset unk_c2b96c
jl short loc_6f3250
mov dword ptr ds:[_ZN17CTheCarGenerators18NumOfCarGeneratorsE], ecx
ret
db 090h,090h,090h
.text ends
end
