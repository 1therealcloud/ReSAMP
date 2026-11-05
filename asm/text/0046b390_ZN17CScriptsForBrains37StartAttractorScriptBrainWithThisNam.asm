.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CScriptsForBrains27StartNewStreamedScriptBrainEhP7CEntityh:near
extern _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca:near
public _ZN17CScriptsForBrains37StartAttractorScriptBrainWithThisNameEPKcP7CEntityh
public loc_46b3c3
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains37StartAttractorScriptBrainWithThisNameEPKcP7CEntityh:
push esi
push edi
mov edi, dword ptr [esp + 010h]
test dword ptr [edi + 0474h], 01800000h
mov esi, ecx
jne short loc_46b3c3
mov eax, dword ptr [esp + 0Ch]
push 5
push eax
call near ptr _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca
test ax, ax
jl short loc_46b3c3
mov ecx, dword ptr [esp + 014h]
push ecx
push edi
push eax
mov ecx, esi
call near ptr _ZN17CScriptsForBrains27StartNewStreamedScriptBrainEhP7CEntityh
loc_46b3c3:
pop edi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
