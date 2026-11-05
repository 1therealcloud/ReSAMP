.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi:near
extern _ZN11CPopulation23m_AppropriateLoadedCarsE:byte
extern _ZN11CPopulation25m_InAppropriateLoadedCarsE:byte
extern _ZN15CLoadedCarGroup12CountMembersEv:near
extern _ZN15CLoadedCarGroup5ClearEv:near
extern _ZN15CLoadedCarGroup9AddMemberEi:near
extern _ZN15CLoadedCarGroup9GetMemberEi:near
public _ZN10CStreaming20ReclassifyLoadedCarsEv
public loc_40aff0
public loc_40b014
public loc_40b027
public loc_40b036
public loc_40b05a
public loc_40b06d
.text segment byte public use32 'CODE'
_ZN10CStreaming20ReclassifyLoadedCarsEv:
sub esp, 060h
push esi
push edi
mov ecx, 0Bh
mov esi, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
lea edi, [esp + 8]
rep movsd
movsw
mov ecx, 0Bh
mov esi, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
lea edi, [esp + 038h]
rep movsd
mov ecx, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
movsw
call near ptr _ZN15CLoadedCarGroup5ClearEv
mov ecx, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
call near ptr _ZN15CLoadedCarGroup5ClearEv
lea ecx, [esp + 8]
xor edi, edi
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
test eax, eax
jle short loc_40b027
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_40aff0:
push edi
lea ecx, [esp + 0Ch]
call near ptr _ZN15CLoadedCarGroup9GetMemberEi
mov esi, eax
push esi
call near ptr _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi
add esp, 4
test al, al
push esi
mov ecx, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
jne short loc_40b014
mov ecx, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
loc_40b014:
call near ptr _ZN15CLoadedCarGroup9AddMemberEi
lea ecx, [esp + 8]
inc edi
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp edi, eax
jl short loc_40aff0
loc_40b027:
lea ecx, [esp + 038h]
xor edi, edi
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
test eax, eax
jle short loc_40b06d
loc_40b036:
push edi
lea ecx, [esp + 03Ch]
call near ptr _ZN15CLoadedCarGroup9GetMemberEi
mov esi, eax
push esi
call near ptr _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi
add esp, 4
test al, al
push esi
mov ecx, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
jne short loc_40b05a
mov ecx, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
loc_40b05a:
call near ptr _ZN15CLoadedCarGroup9AddMemberEi
lea ecx, [esp + 038h]
inc edi
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp edi, eax
jl short loc_40b036
loc_40b06d:
pop edi
pop esi
add esp, 060h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
