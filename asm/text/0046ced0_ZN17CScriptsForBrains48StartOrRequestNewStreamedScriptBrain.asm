.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca:near
extern _ZN17CScriptsForBrains36StartOrRequestNewStreamedScriptBrainEhP7CEntityah:near
public _ZN17CScriptsForBrains48StartOrRequestNewStreamedScriptBrainWithThisNameEPKcP7CEntitya
public loc_46cef8
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains48StartOrRequestNewStreamedScriptBrainWithThisNameEPKcP7CEntitya:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, dword ptr [esp + 014h]
push edi
push eax
mov esi, ecx
call near ptr _ZN17CScriptsForBrains33GetIndexOfScriptBrainWithThisNameEPKca
test ax, ax
jl short loc_46cef8
mov ecx, dword ptr [esp + 010h]
push 1
push edi
push ecx
push eax
mov ecx, esi
call near ptr _ZN17CScriptsForBrains36StartOrRequestNewStreamedScriptBrainEhP7CEntityah
loc_46cef8:
pop edi
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
