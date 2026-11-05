.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording4InitEv:near
extern unk_97d884:byte
extern unk_97f634:byte
public _ZN17CVehicleRecording17InitAtStartOfGameEv
public loc_45a1c0
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording17InitAtStartOfGameEv:
mov eax, offset unk_97d884
jmp short loc_45a1c0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_45a1c0:
mov dword ptr [eax], 0
add eax, 010h
cmp eax, offset unk_97f634
jl short loc_45a1c0
jmp near ptr _ZN17CVehicleRecording4InitEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
