.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca:near
extern unk_964e08:byte
public _ZN17CScriptsForBrains41HasAttractorScriptBrainWithThisNameLoadedEPKc
public loc_46ab4e
public loc_46ab50
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains41HasAttractorScriptBrainWithThisNameLoadedEPKc:
mov eax, dword ptr [esp + 4]
push esi
push 5
push eax
mov esi, ecx
call near ptr _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca
test ax, ax
jl short loc_46ab4e
movsx eax, ax
lea ecx, [eax + eax*4]
movsx eax, word ptr [esi + ecx*4]
lea edx, [eax + eax*4]
mov cl, byte ptr [edx*4 + unk_964e08]
mov al, 1
cmp cl, al
je short loc_46ab50
loc_46ab4e:
xor al, al
loc_46ab50:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
