.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca:near
extern unk_964e08:byte
extern unk_a47b64:byte
public _ZN17CScriptsForBrains39RequestAttractorScriptBrainWithThisNameEPKc
public loc_46aac1
public loc_46aad7
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains39RequestAttractorScriptBrainWithThisNameEPKc:
mov eax, dword ptr [esp + 4]
push esi
push 5
push eax
mov esi, ecx
call near ptr _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca
test ax, ax
jl short loc_46aad7
movsx eax, ax
lea ecx, [eax + eax*4]
movsx eax, word ptr [esi + ecx*4]
lea esi, [esi + ecx*4]
lea edx, [eax + eax*4]
cmp byte ptr [edx*4 + unk_964e08], 1
je short loc_46aac1
add eax, 06676h
db 068h,010h,00h,00h,00h ; push 0x10
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_46aac1:
movsx eax, word ptr [esi]
shl eax, 5
mov cl, byte ptr [eax + unk_a47b64]
lea eax, [eax + unk_a47b64]
inc cl
mov byte ptr [eax], cl
loc_46aad7:
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
