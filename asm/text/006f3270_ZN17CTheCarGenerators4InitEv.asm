.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTheCarGenerators14ProcessCounterE:byte
extern _ZN17CTheCarGenerators18NumOfCarGeneratorsE:byte
extern _ZN17CTheCarGenerators21m_SpecialPlateHandlerE:byte
extern _ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE:byte
extern unk_c279dc:byte
extern unk_c27acc:byte
extern unk_c27aed:byte
extern unk_c2b96d:byte
public _ZN17CTheCarGenerators4InitEv
public loc_6f3292
public loc_6f32a6
.text segment byte public use32 'CODE'
_ZN17CTheCarGenerators4InitEv:
xor edx, edx
mov dword ptr ds:[_ZN17CTheCarGenerators18NumOfCarGeneratorsE], edx
mov byte ptr ds:[_ZN17CTheCarGenerators14ProcessCounterE], dl
mov byte ptr ds:[_ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE], dl
mov dword ptr ds:[_ZN17CTheCarGenerators21m_SpecialPlateHandlerE], edx
mov eax, offset unk_c279dc
or ecx, 0FFFFFFFFh
loc_6f3292:
mov dword ptr [eax - 4], ecx
mov byte ptr [eax], dl
add eax, 010h
cmp eax, offset unk_c27acc
jl short loc_6f3292
mov eax, offset unk_c27aed
loc_6f32a6:
mov byte ptr [eax], dl
add eax, 020h
cmp eax, offset unk_c2b96d
jl short loc_6f32a6
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
