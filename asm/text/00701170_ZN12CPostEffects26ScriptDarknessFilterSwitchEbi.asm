.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects17m_bDarknessFilterE:byte
extern _ZN12CPostEffects21m_DarknessFilterAlphaE:byte
extern _ZN12CPostEffects28m_DarknessFilterAlphaDefaultE:byte
public _ZN12CPostEffects26ScriptDarknessFilterSwitchEbi
public loc_70118f
public loc_70119b
public loc_7011a7
.text segment byte public use32 'CODE'
_ZN12CPostEffects26ScriptDarknessFilterSwitchEbi:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN12CPostEffects17m_bDarknessFilterE], al
mov eax, dword ptr [esp + 8]
cmp eax, -1
jne short loc_70118f
mov ecx, dword ptr ds:[_ZN12CPostEffects28m_DarknessFilterAlphaDefaultE]
mov dword ptr ds:[_ZN12CPostEffects21m_DarknessFilterAlphaE], ecx
ret
loc_70118f:
test eax, eax
jge short loc_70119b
xor eax, eax
mov dword ptr ds:[_ZN12CPostEffects21m_DarknessFilterAlphaE], eax
ret
loc_70119b:
cmp eax, 0FFh
jle short loc_7011a7
mov eax, 0FFh
loc_7011a7:
mov dword ptr ds:[_ZN12CPostEffects21m_DarknessFilterAlphaE], eax
ret
db 090h,090h,090h
.text ends
end
