.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern sub_4ef520:near
public _ZN20CAEScriptAudioEntity28IsMissionAudioSampleFinishedEh
public loc_4ebfed
public loc_4ec00d
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntity28IsMissionAudioSampleFinishedEh:
mov al, byte ptr [esp + 4]
cmp al, 4
jb short loc_4ebfed
mov al, 1
ret 4
loc_4ebfed:
cmp al, 2
jb short loc_4ec00d
movzx ax, al
mov ecx, offset AESoundManager
add eax, 01Ah
push eax
call near ptr sub_4ef520
neg ax
sbb al, al
inc al
ret 4
loc_4ec00d:
movzx edx, al
add edx, 5
shl edx, 5
cmp dword ptr [edx + ecx*1], 0
sete al
ret 4
.text ends
end
