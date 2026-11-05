.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca:near
extern unk_a47b64:byte
public _ZN17CScriptsForBrains52MarkAttractorScriptBrainWithThisNameAsNoLongerNeededEPKc
public loc_46ab15
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains52MarkAttractorScriptBrainWithThisNameAsNoLongerNeededEPKc:
mov eax, dword ptr [esp + 4]
push esi
push 5
push eax
mov esi, ecx
call near ptr _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca
test ax, ax
jl short loc_46ab15
movsx eax, ax
lea ecx, [eax + eax*4]
movsx ecx, word ptr [esi + ecx*4]
shl ecx, 5
mov al, byte ptr [ecx + unk_a47b64]
test al, al
lea ecx, [ecx + unk_a47b64]
jbe short loc_46ab15
dec al
mov byte ptr [ecx], al
loc_46ab15:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
